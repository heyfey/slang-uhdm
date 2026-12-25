parameter int foo = 32'H7fFF;
module child(output logic signed [31:0] o);
  assign o = foo;
endmodule
module top(output logic signed [31:0] o1, output logic [7:0] o2,
           output logic signed [31:0] o3, output logic signed [31:0] o4,
           output logic signed [31:0] o5, output logic signed [31:0] o6,
           output logic signed [31:0] o7, output logic signed [31:0] o8);
  localparam int L = foo;
  assign o1 = foo;
  assign o2 = foo;
  assign o3[15:0] = foo;
  assign o4 = L;
  assign o5 = foo + 1;
  if (1) begin : g
    assign o6 = foo;
  end
  child c1(.o(o7));
  child c2(.o(o8));
endmodule
