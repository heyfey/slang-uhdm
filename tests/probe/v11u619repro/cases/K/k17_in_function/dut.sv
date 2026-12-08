package pk;
  parameter logic [7:0] P = 8'd3 + 8'd4;
endpackage
module dut import pk::*; (input logic [7:0] a, output logic o);
  function automatic logic f(input logic [7:0] v);
    case (v)
      P: return 1'b1;
      default: return 1'b0;
    endcase
  endfunction
  assign o = f(a);
endmodule
