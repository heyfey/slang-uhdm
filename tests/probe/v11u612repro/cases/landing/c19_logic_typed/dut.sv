module dut #(parameter logic [3:0] A = 4'h3, parameter logic [3:0] B = 4'h3) (output logic o);
  localparam logic OK = A === B;
  assign o = OK;
endmodule
