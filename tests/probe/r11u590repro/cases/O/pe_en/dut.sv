package p;
  typedef enum logic [3:0] {A, B} T;
endpackage
module dut #(parameter bit P = 1'b1) (input logic [3:0] i, output logic [3:0] o);
  import p::T;
  if (P) begin : g
    T w;
    assign o = i;
  end
endmodule
