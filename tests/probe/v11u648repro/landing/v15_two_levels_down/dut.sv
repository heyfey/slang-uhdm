package p;
  typedef logic [1:0] t;
  typedef enum logic [1:0] {A, B} e;
  typedef struct packed {logic [1:0] f;} s;
endpackage
module leaf #(parameter int N = 4) (
  input logic [7:0] a,
  output logic [7:0] b);
  p::t [N-1:0] v;
  assign v = a;
  assign b = v;
endmodule
module mid (input logic [7:0] a, output logic [7:0] b);
  leaf u (.a(a), .b(b));
endmodule
module dut (input logic [7:0] a, output logic [7:0] b);
  mid w (.a(a), .b(b));
endmodule
