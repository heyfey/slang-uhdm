package p;
  typedef struct packed {logic [3:0] a;} T;
endpackage

module dut #(parameter bit P = 1'b1) (input logic [3:0] i, output logic [3:0] o);
  if (P) begin : g0
    import p::*;
    if (P) begin : g
      T w;
      assign o = i;
    end
  end
endmodule
