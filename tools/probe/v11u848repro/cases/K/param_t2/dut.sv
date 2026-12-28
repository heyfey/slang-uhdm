// v848 grid K (kinds x texts parseName still threw on): kind param, escaped name \\
module top(input logic i, output logic o);
  localparam int \\ = 3;
  assign o = i & (\\ == 3);
endmodule
