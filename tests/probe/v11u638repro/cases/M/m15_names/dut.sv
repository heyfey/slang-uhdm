typedef logic [7:0] word_t;
module core(input word_t [2:0][1:0] bus_in, output logic flag);
  assign flag = bus_in[0][0][0];
endmodule
