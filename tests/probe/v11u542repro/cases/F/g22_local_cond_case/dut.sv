function automatic logic f(input logic a, input logic b);
  logic [1:0] t;
  t = {a, b};
  case (t)
    2'b00: return 1'b0;
    default: return 1'b1;
  endcase
endfunction
module dut (input logic a, input logic b, output logic o);
  assign o = f(a, b);
endmodule
