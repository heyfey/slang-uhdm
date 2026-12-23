module dut #(parameter int A = 3, parameter int B = 0) (output logic o);
  localparam OK = A -> B;
  assign o = OK;
endmodule
