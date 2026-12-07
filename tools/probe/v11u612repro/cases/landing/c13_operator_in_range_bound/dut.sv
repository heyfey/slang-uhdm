module dut #(parameter int A = 3, parameter int B = 3) (output logic [4:0] o);
  logic [(A === B) + 3 : 0] v;
  assign v = '0;
  assign o = v;
endmodule
