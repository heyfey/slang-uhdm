function automatic logic f(input logic [1:0] a, input logic b);
  case (a)
    2'd0: return b;
    default: return 1'b0;
  endcase
endfunction
module dut (input logic [1:0] a, input logic b, output logic o);
  assign o = f(a, b);
endmodule
