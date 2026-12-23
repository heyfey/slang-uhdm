module dut #(parameter int A = 3, parameter int B = 3) (output logic [1:0] o);
  localparam bit [1:0] TWO = {A === B, A !== B};
  assign o = TWO;
endmodule
