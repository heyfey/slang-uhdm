// verifier 877 attack grid GA: what stands before an unnamed if-generate
module m01 #(parameter P = 1) (input logic a, output logic b);
  logic c;
  always_comb begin c = a; end
  if (P == 1) begin assign b = a; end
endmodule
module m02 #(parameter P = 1) (input logic a, output logic b);
  logic c;
  always_ff @(posedge a) begin c <= a; end
  if (P == 1) begin assign b = a; end
endmodule
module m03 #(parameter P = 1) (input logic a, output logic b);
  logic c;
  always_latch begin if (a) c <= a; end
  if (P == 1) begin assign b = a; end
endmodule
module m04 #(parameter P = 1) (input logic a, output logic b);
  logic c;
  always @(a) begin begin begin c = a; end end end
  if (P == 1) begin assign b = a; end
endmodule
module m05 #(parameter P = 1) (input logic a, output logic b);
  logic c;
  initial for (int i = 0; i < 2; i++) begin c = a; end
  if (P == 1) begin assign b = a; end
endmodule
module m06 #(parameter P = 1) (input logic a, output logic b);
  logic c;
  initial while (a) begin c = a; end
  if (P == 1) begin assign b = a; end
endmodule
module m07 #(parameter P = 1) (input logic a, output logic b);
  logic c;
  initial repeat (2) begin c = a; end
  if (P == 1) begin assign b = a; end
endmodule
module m08 #(parameter P = 1) (input logic a, output logic b);
  logic c;
  initial forever begin #1 c = a; end
  if (P == 1) begin assign b = a; end
endmodule
module m09 #(parameter P = 1) (input logic a, output logic b);
  logic c;
  initial do begin c = a; end while (a);
  if (P == 1) begin assign b = a; end
endmodule
module m10 #(parameter P = 1) (input logic a, output logic b);
  logic c;
  initial assert (a) begin c = a; end else begin c = 0; end
  if (P == 1) begin assign b = a; end
endmodule
module m11 #(parameter P = 1) (input logic a, output logic b);
  logic c;
  initial #1 begin c = a; end
  if (P == 1) begin assign b = a; end
endmodule
module m12 #(parameter P = 1) (input logic a, output logic b);
  logic c;
  always @(a) if (a) begin c = 1; end else if (c) begin c = 0; end else begin c = a; end
  if (P == 1) begin assign b = a; end
endmodule
module m13 #(parameter P = 1) (input logic a, output logic b);
  logic c;
  initial fork begin c = a; end begin c = 0; end join
  if (P == 1) begin assign b = a; end
endmodule
module m14 #(parameter P = 1) (input logic a, output logic b);
  logic c;
  initial begin c = a; end
  initial begin c = 0; end
  if (P == 1) begin assign b = a; end
endmodule
module m15 #(parameter P = 1) (input logic a, output logic b);
  logic c;
  if (P == 1) begin assign b = a; end
  initial begin c = a; end
endmodule
module m16 #(parameter P = 1) (input logic a, output logic b);
  logic c;
  initial blk: begin c = a; end
  if (P == 1) begin assign b = a; end
endmodule
module m17 #(parameter P = 1) (input logic a, output logic b);
  logic c;
  generate
    initial begin c = a; end
  endgenerate
  if (P == 1) begin assign b = a; end
endmodule
module m18 #(parameter P = 1) (input logic a, output logic b);
  logic c;
  initial case (a) 1'b0: begin c = 0; end default: begin c = 1; end endcase
  if (P == 1) begin assign b = a; end
endmodule
module m19 #(parameter P = 1) (input logic a, output logic b);
  logic c;
  initial begin c = a; end
  if (P == 0) begin assign b = 0; end
  if (P == 1) begin assign b = a; end
endmodule
module m20 #(parameter P = 1) (input logic a, output logic b);
  logic [1:0] c;
  initial foreach (c[i]) begin c[i] = a; end
  if (P == 1) begin assign b = a; end
endmodule
