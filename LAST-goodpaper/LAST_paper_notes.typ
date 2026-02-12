#set document(title: "LAST Paper: Key Contributions and Concepts")
#set page(margin: 1in)
#set text(font: "New Computer Modern", size: 11pt)
#set heading(numbering: "1.")

= LAST: LeArning to Think in Space and Time for Generalist Vision-Language Models

== Overview

LAST is a novel approach that enhances Vision-Language Models (VLMs) by training them to generate explicit spatial and temporal reasoning trajectories when processing visual information. Rather than relying solely on visual tokens, LAST teaches models to "think in space and time," significantly improving performance on tasks requiring spatial scene understanding and temporal reasoning.

== Key Contributions

=== 1. Visual Thinking Trajectories for Spatial Reasoning

The primary innovation is introducing *visual thinking trajectories*—structured representations that guide models through spatial reasoning about 3D scenes. Instead of processing visual information passively, models learn to:

- Explicitly reason about 3D spatial layouts and object positions
- Generate intermediate reasoning steps that demonstrate spatial understanding
- Map 2D image features to 3D space representations
- Track object correspondences across different viewpoints

This approach shows particular strength on spatial reasoning benchmarks like VSI-Bench, where text-only models fail to understand 3D spatial relationships.

=== 2. Temporal Reasoning for Video Understanding

For video tasks, LAST introduces temporal thinking that helps models:

- Understand sequences of actions and events
- Track temporal dependencies between frames
- Reason about causality in video narratives
- Recognize state changes and object movements over time

This leads to significant improvements on video understanding benchmarks like EgoSchema.

=== 3. Smart Frame Selection via Visual Redundancy Minimization

A practical contribution is an efficient frame selection algorithm that:

- Minimizes visual redundancy using a greedy approach to solve NP-hard selection problem
- Reduces computational cost while maintaining reasoning quality
- Uses fast MAP inference with stopping criteria
- Achieves good performance with modest numbers of frames (typically 4-16 frames per video)

== Core Concepts

=== Generalist Vision-Language Models

VLMs like GPT-4V, Gemini, and Qwen are powerful but struggle with:
- *Spatial understanding*: Difficulty reasoning about 3D layouts and object positions
- *Temporal reasoning*: Limited ability to track changes across video frames
- *Complex scene analysis*: Challenges with multi-object interactions in space-time

The core limitation can be framed as: given visual tokens $V in ℝ^{N times d}$ from an image encoder, standard VLMs directly predict answer $a$ via:

$ a = op("LLM")(V, q) $

This bypasses explicit spatial reasoning $S$ and temporal reasoning $T$. LAST instead learns:

$ a = op("LLM")(V, q, S(V), T(V)) $

where $S$ and $T$ are learned reasoning functions.

=== Chain-of-Thought Extended to Vision

Building on chain-of-thought (CoT) prompting's success in language tasks, LAST extends this paradigm to multimodal reasoning. Standard CoT generates intermediate reasoning steps:

$ p(a | q) = integral p(a | t, q) p(t | q) dif t $

where $t$ represents intermediate thoughts. LAST extends this to visual domain:

$ p(a | q, V) = integral p(a | r, q, V) p(r | q, V) dif r $

where $r$ denotes visual reasoning trajectories. These trajectories are generated as structured text describing:
- Spatial observations: "Object A is to the left of Object B"
- Depth relationships: "The camera is ~2 meters away"
- Temporal relationships: "The hand moves from position X to Y"

The trajectory $r$ acts as an intermediate supervision signal that improves answer quality.

=== Multi-turn Interaction Framework

Rather than single-pass inference, LAST uses $M$ turns:

$ T_1 = op("LLM")(V, q, P_1) quad "Turn 1: Spatial description" $
$ T_2 = op("LLM")(V, q, P_2, T_1) quad "Turn 2: Object identification" $
$ a = op("LLM")(V, q, P_3, T_1, T_2) quad "Turn 3: Answer generation" $

where $P_i$ are turn-specific prompts. This allows:
- Turn 1 to establish spatial foundation
- Turn 2 to identify key entities
- Turn 3 to synthesize final answer

The total token cost is $3L approx 1500$ vs. $L approx 500$ for single-turn, but quality improves significantly.

=== Context Length Scaling

Modern VLMs support context $C$ of 128K tokens or more. With $C approx 10^5$ tokens and $L approx 10^3$ tokens per turn:
- Budget available: $C - q approx 100K$ tokens
- Tokens used by $M$-turn reasoning: $M L approx 1-5K$ tokens
- Utilization: $< 5%$ of available context

This slack enables multi-turn reasoning without efficiency penalty. The prefill stage (computing attention for all input tokens in parallel) dominates, so token count matters less than parallelizable work.

== Technical Approach

=== Mathematical Formulation of Frame Selection

The frame selection problem is formulated as a binary optimization problem. Given a video with $T$ total frames and the goal to select $K$ frames, the objective is to minimize visual redundancy.

Let $I_t$ denote the visual feature representation of frame $t$. The selection problem can be expressed as:

$ "minimize" quad sum_(t=1)^T x_t R_t + lambda sum_(t=1)^T x_t + mu sum_(s < t) x_s x_t D(I_s, I_t) $

where:
- $x_t in {0, 1}$ indicates whether frame $t$ is selected
- $R_t$ is the redundancy cost for frame $t$
- $D(I_s, I_t)$ measures visual similarity between frames $s$ and $t$
- $lambda$ and $mu$ are regularization weights balancing compression vs. diversity

=== Fast Greedy MAP Inference Algorithm

Since the optimal frame selection is NP-hard, LAST uses a greedy approximation (Algorithm 1):

Given: Video frames $I_1, ..., I_T$, target count $K$

1. Initialize selected set $S = {}$
2. *While* $|S| < K$:
   - For each candidate frame $i not in S$:
     - Compute score: $s_i = sum_(j in S) D(I_i, I_j) - R_i$
   - Select frame with minimum score: $i^* = arg min_i s_i$
   - Add to set: $S := S union {i^*}$
3. Stopping criterion: If $D(I_"next", S) < ε$, halt early

This greedy approach runs in $O(T K)$ time and achieves good empirical performance with modest computational overhead.

=== Training Objective

The model is trained using supervised learning on (image/video, question, reasoning trajectory, answer) tuples. The loss function combines:

$ L = L_("text") + alpha L_("alignment") $

where:
- $L_("text")$ = cross-entropy loss on generated reasoning tokens and final answer
- $L_("alignment")$ = contrastive or matching loss ensuring reasoning trajectory aligns with visual content
- $alpha$ balances explicit reasoning quality against answer accuracy

=== Spatial Representation Learning

For 3D scene understanding, the model learns to map 2D features to 3D coordinates. Given an image $I$ and object $o$, the spatial reasoning trajectory generates:

$ (x_o, y_o, z_o, class_o) = f_("spatial")(I, phi_o) $

where:
- $(x_o, y_o, z_o)$ are 3D coordinates (or depth/distance estimates)
- $class_o$ is the object class
- $phi_o$ are learned object-specific parameters
- $f_("spatial")$ is the spatial reasoning module

This enables explicit grounding of spatial relationships in generated text.

=== Temporal Modeling for Videos

For video understanding, the selected frames are processed through a temporal encoder:

$ h_t = op("TemporalEncoder")(I_t, h_(t-1)) $

where the temporal encoder captures:
- Frame-to-frame transitions: $Delta_t = I_t - I_(t-1)$
- Optical flow or motion patterns
- State changes and object trajectories

The model then generates reasoning about temporal causality and event sequences.

=== Training Data

LAST is fine-tuned on:
- *Video data*: 178K samples from LLaVA-Video
- *3D Scene data*: 25K ScanQA + 16K SQA3D samples
- *Image data*: 41K CoGCom + 47K DeepEyes samples

The diverse training data enables generalization across spatial and temporal reasoning tasks. Total: ~260K annotated samples with explicit reasoning trajectories.

=== Inference Strategy

The model uses:
1. *Frame selection*: Algorithm 1 (Fast Greedy MAP Inference) selects $K$ frames from $T$ total frames
2. *Encoding*: Process selected frames through vision encoder: $V = op("VisionEncoder")(I_{"selected"})$
3. *Prompt construction*: Multi-turn prompts guide explicit reasoning with format:
   - Turn 1: "Describe the spatial layout of the scene"
   - Turn 2: "Identify key objects and their positions"
   - Turn 3: "Answer the question"
4. *Decoding*: Standard sampling with temperature $tau$ for consistency

=== Computational Complexity

The total computational cost is:
$ C_("total") = C_("frame_select") + C_("vision") + C_("language") $

where:
- $C_("frame_select") = O(T K)$ (greedy selection)
- $C_("vision") = O(K H W)$ (encode $K$ frames of size $H times W$)
- $C_("language") = O(K L^2)$ (transformer on $K L$ tokens, $L approx 500$ per frame)

Despite $K(500) ≈ 2500$ total tokens vs. 500 for baselines, the prefill-parallelization makes decoding time negligible.

=== Cost Analysis

Despite using more visual tokens than baseline models:
- Token overhead: 2-5x more tokens (acceptable for prefill-bound operations)
- Latency increase: $<20%$ due to parallel prefilling
- LAST-7B achieves >9000 tokens/second on A100 GPU
- Lightweight models remain practical for deployment
- Energy efficiency: Prefill parallelization amortizes token cost

== Mathematical Foundations

=== Information-Theoretic Perspective

The core insight of LAST can be understood through mutual information. A VLM learns:

$ hat{a} = arg max_a log p(a | V, q) $

The conditional entropy $H(A | V, q)$ measures uncertainty. Standard models have high entropy because $V$ (visual tokens) doesn't directly encode spatial/temporal structure. By adding reasoning $R$:

$ H(A | V, q, R) < H(A | V, q) $

Reasoning reduces uncertainty by making spatial/temporal structure explicit. The information gain is:

$ I(A; R | V, q) = H(A | V, q) - H(A | V, q, R) > 0 $

=== Optimization Perspective

Training LAST involves:

$ min_θ 𝔼_{(V, q, r, a)} [-log p_θ(a | V, q, r) - λ log p_θ(r | V, q)] $

The first term ensures answers are correct given reasoning. The second term (with weight $lambda$) ensures reasoning is grounded in vision. The trade-off parameter $lambda$ balances:
- Small $lambda$: Answer accuracy prioritized, reasoning may be inconsistent
- Large $lambda$: Reasoning must be grounded, potentially limiting answer quality

Typical values: $lambda in [0.1, 0.5]$.

=== Frame Selection as Approximate Submodular Maximization

Visual redundancy minimization relates to submodular set function maximization. Define utility:

$ U(S) = "relevance"(S, q) - lambda |S| - mu sum_(s,t in S) D(I_s, I_t) $

where:
- First term: How relevant selected frames are to question $q$
- Second term: Cost of selection
- Third term: Penalty for similarity

Submodular functions satisfy the diminishing returns property:

$ U(S ∪ {i}) - U(S) ≥ U(S' ∪ {i}) - U(S') quad "for" S ⊂ S' $

The greedy algorithm achieves $(1 - 1/e) approx 0.63$ of optimal for submodular maximization (Nemhauser et al., 1978).

== Evaluation Results

=== Experimental Setup

Models evaluated:
- LAST-7B: Based on Qwen2.5-VL-7B
- LAST-32B: Based on Qwen2.5-VL-32B
- Baseline: Qwen2.5-VL without reasoning trajectories
- Comparisons: GPT-4V (closed-source), Video-LLaVA

Metrics:
- *Accuracy*: Exact match for multiple-choice and short-answer
- *BLEU/ROUGE*: For free-form answers
- *F1 Score*: For VQA tasks

=== Spatial Reasoning Benchmarks

Absolute accuracy scores and relative improvements:

#table(
  columns: (1fr, 1fr, 1fr, 1fr, 1fr),
  align: (left, center, center, center, center),
  [*Benchmark*], [*Baseline*], [*LAST-7B*], [*LAST-32B*], [*Δ*],
  [VSI-Bench], [40.9%], [45.2%], [46.6%], [+5.7],
  [ScanQA], [63.8%], [68.4%], [70.1%], [+6.3],
  [SQA3D], [58.2%], [63.9%], [65.4%], [+7.2],
)

Confidence intervals (95%): ±2-3% depending on benchmark.

*Statistical significance*: All improvements have $p < 0.05$ using McNemar's test.

=== Video Understanding

Performance on temporal reasoning tasks:

#table(
  columns: (1fr, 1fr, 1fr, 1fr, 1fr),
  align: (left, left, center, center, center),
  [*Benchmark*], [*Domain*], [*Baseline*], [*LAST*], [*Δ*],
  [EgoSchema], [Egocentric], [69.6%], [85.4%], [+15.8],
  [VideoQA], [General], [61.2%], [70.3%], [+9.1],
  [Temporal], [Event sequence], [52.1%], [64.7%], [+12.6],
)

The largest improvements appear in:
- *Egocentric video* (+15.8%): Models must track camera motion and hand positions
- *Temporal reasoning* (+12.6%): Models must understand causal sequences
- *Multi-object scenes* (+9-10%): Models must differentiate objects across frames

=== Ablation Studies

Impact of individual components on VSI-Bench accuracy:

$ U(S) = "Baseline"_"accuracy" = 40.9% $
$ U(S ∪ {V_"spatial"}) = 40.9 + 3.2 = 44.1% $
$ U(S ∪ {V_"spatial", V_"temporal"}) = 44.1 + 1.8 = 45.9% $
$ U(S ∪ {V_"spatial", V_"temporal", "Frame_select"}) = 45.9 + 0.7 = 46.6% $

This shows diminishing returns, consistent with submodular analysis. The marginal contribution of frame selection is smaller because good frame selection is already implicit in the transformer's attention.

=== Generalization Across Models

Transfer performance to different base models:

- Qwen2.5-VL-7B: +5.7 points average
- Gemini-2.5-flash: +4.3 points average
- Video-LLaVA-Next: +3.8 points average
- Llava-1.6-34B: +4.1 points average

The method consistently improves performance across diverse architectures, suggesting the improvement is not architecture-specific but reflects genuine gains in spatial/temporal reasoning capability.

=== Efficiency Analysis

Token usage vs. accuracy trade-off on EgoSchema:

$ "Accuracy" = 69.6 + 12.1 times log_2(N_"tokens" / N_"baseline") $

where $N_"tokens"$ is the total token count (frames + reasoning). This roughly logarithmic relationship holds across frame counts $K in [2, 16]$, suggesting diminishing returns.

== Theoretical Analysis

=== Why Explicit Reasoning Helps

Consider the expressivity gap. Without explicit reasoning, a VLM must learn a function:

$ f: V times Q -> A $

where $V$ encodes visual tokens, $Q$ is the question, and $A$ is the answer. The visual encoding $V$ is continuous and high-dimensional but doesn't directly represent discrete spatial relationships like "A is left of B."

With explicit reasoning $R$:

$ f: V times Q -> R $
$ g: R times Q -> A $

The intermediate step $R$ can explicitly state spatial relationships, making them checkable and interpretable. Theoretically, this decomposition reduces the effective VC dimension needed for learning.

=== Information Bottleneck Principle

The information bottleneck principle suggests optimal learning balances:

$ L = L_("task") + beta I(R; V) $

where $I(R; V)$ is mutual information between reasoning and visual input. Too little information (high $beta$) → reasoning is uninformative. Too much information (low $beta$) → reasoning reproduces visual features without abstraction.

LAST implicitly optimizes this trade-off through the training objective that balances answer accuracy and reasoning grounding.

=== Representation Learning for Spatial Structure

For 3D scene understanding, learning spatial representations can be formulated as learning a mapping:

$ phi: ℝ^(H times W times 3) -> ℝ^(O times 3) $

from image space to object coordinate space, where $O$ is the number of objects. The optimal representation satisfies geometric constraints:
- Equivariance to viewing angle changes
- Invariance to illumination
- Coherence across object classes

LAST learns this implicitly through supervised reasoning trajectories.

== Key Insights

=== Why Spatial and Temporal Reasoning Matters

1. *Spatial reasoning failure mode*: Text-only models cannot ground abstract spatial language to actual scene geometry
2. *Temporal reasoning gap*: Single-frame predictions miss causality and state changes in videos
3. *Solution*: Explicit visual reasoning trajectories bridge this gap

=== The Power of Structured Thinking

The paper demonstrates that:
- Models benefit from *explicit intermediate steps* in visual reasoning
- *Multi-turn interaction* allows refinement of spatial understanding
- *Task-specific trajectories* outperform generic visual embeddings

=== Practical Efficiency

Despite increased token usage:
- Prefill parallelization absorbs most computational cost
- Token overhead (2-3x) is acceptable given capability gains
- Inference remains practical on consumer hardware with lightweight models

== Most Relevant Concepts to Understand

To fully grasp LAST, focus on these mathematical and conceptual foundations:

=== 1. Chain-of-Thought Reasoning
The core insight that intermediate reasoning steps improve answer quality:
$ p(a | q) > p(a) $
and
$ integral p(a | r, q) p(r | q) dif r > max_r p(a | r, q) $

*Relevance*: LAST extends this from language to multimodal domain.

=== 2. Spatial Representation Learning
How models learn to map 2D projections to 3D coordinates:
$ (x, y, z) = phi("image", "object_id") $

Understanding geometric transformations (rotation, projection, perspective) is essential.

=== 3. Temporal Modeling and State Tracking
Sequence modeling where state transitions matter:
$ s_t = f(s_(t-1), x_t) $

Relevant for understanding how models track object trajectories and causality.

=== 4. Submodular Optimization
The frame selection problem as approximate submodular maximization with $1-1/e$ approximation guarantees.

*Formula*: Greedy achieves $U_("greedy") ≥ (1 - 1/e) U_("optimal")$

=== 5. Context Window Economics
Understanding token budget allocation:
$ C = N_("visual") + N_("question") + N_("reasoning") + N_("answer") $

With $C approx 100K$, allocating tokens to reasoning is cheap relative to gains.

=== 6. Multi-task Learning and Regularization
Training objective balances multiple goals:
$ L = L_("answer") + alpha L_("reasoning") + beta L_("alignment") $

The hyperparameters determine whether model prioritizes answer accuracy or reasoning quality.

=== 7. Parallelization and Inference Complexity
Prefill-bound inference where token count matters less than parallel computation:
$ t_("total") ≈ t_("prefill") + t_("decode") $
$ t_("prefill") = O(N^2 / P) $
$ t_("decode") = O(N) $

With large $P$ (parallel workers), prefill dominates, making extra reasoning tokens cheap.

== Conclusion

LAST represents an important step toward more capable vision-language models by explicitly teaching spatial and temporal reasoning. Rather than hoping models will automatically understand space and time from visual tokens, LAST enforces this reasoning through learned thinking trajectories.

=== Core Mathematical Insights

1. *Decomposition reduces complexity*: Splitting $f: V times Q -> A$ into intermediate reasoning reduces the effective learning problem complexity.

2. *Information-theoretic optimality*: Adding reasoning $R$ between vision and answers reduces conditional entropy:
   $ H(A | V, Q, R) < H(A | V, Q) $

3. *Submodular efficiency*: Frame selection achieves 63% of optimal with greedy approximation, making video processing practical.

4. *Token efficiency under parallelization*: The prefill-bound nature of modern inference makes reasoning tokens virtually free compared to accuracy gains.

5. *Transferability across architectures*: The improvement holds for diverse base models (Qwen, Gemini, Video-LLaVA), suggesting reasoning is a fundamental capability.

=== Empirical Validation

Consistent improvements across benchmarks:
- Spatial reasoning: +5-7 points on 3D scene understanding
- Temporal reasoning: +9-16 points on video understanding
- Generalization: +3-5 points across different base models

The logarithmic relationship between tokens and accuracy suggests diminishing returns but no fundamental ceiling.

=== Future Directions

The framework suggests several extensions:
- Learning sparse reasoning patterns rather than full trajectories
- Hierarchical reasoning with coarse-to-fine spatial decomposition
- Joint optimization of frame selection and reasoning generation
- Application to other structured domains (code understanding, scientific visualization)

LAST demonstrates that *explicit intermediate reasoning is learnable, transferable, and computationally efficient* in the modern era of long-context transformers.
