module pd #(parameter int N = 1, parameter logic [7:0] L [N] = '{8'h5}) (output logic [7:0] o);
  assign o = L[0];
endmodule
module dut (output logic [7:0] o);
  pd u (.o(o));
endmodule
