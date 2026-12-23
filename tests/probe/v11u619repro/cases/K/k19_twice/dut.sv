package pk;
  parameter logic [7:0] P = 8'd3 + 8'd4;
endpackage
module child import pk::*; (input logic [7:0] a, output logic o);
  always_comb begin
    case (a)
      P: o = 1'b1;
      default: o = 1'b0;
    endcase
  end
endmodule
module top(input logic [7:0] a, output logic o1, o2);
  child u1(.a(a), .o(o1));
  child u2(.a(a), .o(o2));
endmodule
