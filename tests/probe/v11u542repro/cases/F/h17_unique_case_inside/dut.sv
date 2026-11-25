function automatic logic f(input logic a, input logic b);
  unique case ({a, b}) inside
    2'b1?: return 1'b1;
    default: ;
  endcase
  return 1'b0;
endfunction
module dut (input logic a, input logic b, output logic o);
  assign o = f(a, b);
endmodule
