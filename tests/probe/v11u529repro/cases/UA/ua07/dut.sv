module child(input logic [39:0] in, output logic [39:0] o);
  assign o = in;
endmodule
module top(output logic [39:0] o1, output logic [39:0] o2, output logic [39:0] o3);
  child c1(.in('h80000000), .o(o1));
  child c2('sh80000000, o2);
  child c3(.in('b1), .o(o3));
endmodule
