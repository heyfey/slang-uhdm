package key_pkg;
  parameter int KEY_W = 128;
  parameter int NONCE_W = 64;
  typedef logic [KEY_W-1:0] key_t;
  typedef logic [NONCE_W-1:0] nonce_t;
  typedef logic [7:0][19:0] perm_t;
  parameter key_t   KeyDefault   = 128'h14e8cecae3040d5e12286bb3cc113298;
  parameter nonce_t NonceDefault = 64'hf79780bc735f3843;
  parameter perm_t  PermDefault  = 160'h1e35ecba467fd1b12e958152c04fa43878a8daed;
  parameter logic [64:0] OddDefault = 65'h1_0000_0000_dead_beef;
endpackage
module leaf import key_pkg::*; #(
  parameter bit     Wb       = 1'b0,
  parameter key_t   Key      = KeyDefault,
  parameter nonce_t Nonce    = NonceDefault,
  parameter perm_t  Perm     = PermDefault,
  parameter logic [64:0] Odd = OddDefault
) (input logic clk, output logic [127:0] k_o, output logic [63:0] n_o);
  localparam int unsigned STAGES = Wb ? 2 : 1;
  localparam int unsigned DEPTH  = Wb ? 4 : STAGES + 2;
  logic [31:0] stage_q [STAGES+1];
  logic [7:0]  deep_q  [DEPTH];
  logic        vld_q   [STAGES];
  assign k_o = Key ^ {Perm[0], Perm[1], Perm[2], Perm[3], 48'h0};
  assign n_o = Nonce ^ Odd[63:0];
  always_ff @(posedge clk) begin
    stage_q[0] <= k_o[31:0];
    deep_q[0]  <= n_o[7:0];
    vld_q[0]   <= 1'b1;
  end
endmodule
module wrap import key_pkg::*; #(
  parameter key_t  Key  = KeyDefault,
  parameter perm_t Perm = PermDefault
) (input logic clk, output logic [127:0] k_o, output logic [63:0] n_o);
  leaf #(.Wb(1'b1), .Key(Key), .Perm(Perm)) u_leaf (.clk, .k_o, .n_o);
endmodule
module top (input logic clk, output logic [127:0] k0, k1, output logic [63:0] n0, n1);
  wrap u_w (.clk, .k_o(k0), .n_o(n0));
  leaf u_l (.clk, .k_o(k1), .n_o(n1));
endmodule
