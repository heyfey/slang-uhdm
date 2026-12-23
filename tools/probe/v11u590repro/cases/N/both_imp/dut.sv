package p2;
  typedef logic [3:0] T;
endpackage
typedef struct packed {logic [3:0] a;} T;
module dut #(parameter bit P = 1'b1) (input logic [3:0] i, output logic [3:0] o);
  import p2::T;
  if (P) begin : g
    T w;
    assign o = i;
  end
endmodule
