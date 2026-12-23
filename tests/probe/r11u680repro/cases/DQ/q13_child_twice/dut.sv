module core(output logic [31:0] o);
  logic [31:0] m [0:3];
  assign m = '{default: 32'h5};
  assign o = m[0];
endmodule
module top(output logic [31:0] o, output logic [31:0] p);
  core u(.o);
  core v(.o(p));
endmodule
