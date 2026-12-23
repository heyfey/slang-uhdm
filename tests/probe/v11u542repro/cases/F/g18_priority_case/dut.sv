function automatic logic f(input logic a, input logic b);
  priority case ({a, b})
    2'b11: return 1'b1;
    default: return 1'b0;
  endcase
endfunction
module dut (input logic a, input logic b, output logic o);
  assign o = f(a, b);
endmodule
