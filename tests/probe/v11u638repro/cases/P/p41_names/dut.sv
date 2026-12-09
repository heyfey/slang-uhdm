typedef logic [7:0] byte_t;
module dut_core #(parameter int DEPTH = 3)(input byte_t [DEPTH-1:0] data_in, output logic flag);
  assign flag = data_in[0][0];
endmodule
