package p;
  parameter int W = 4;
  typedef logic [W-1:0] t_t;
endpackage
module leaf import p::*; (input logic [3:0] a, output logic [3:0] b);
  case ($bits(t_t))
    4: begin : g
      assign b = a;
    end
    default: begin : h
      assign b = ~a;
    end
  endcase
endmodule
module dut #(parameter bit E = 1'b1) (input logic [3:0] a, output logic [3:0] b);
  if (E) begin : g
    leaf u (.a(a), .b(b));
  end
endmodule
