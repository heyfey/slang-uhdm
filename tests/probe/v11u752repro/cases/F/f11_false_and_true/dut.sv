module sub(output logic [3:0] o); assign o = '0; endmodule
module top(output logic [3:0] o, output logic [3:0] p);
  if (0) begin : g sub u(.o(o)); end
  if (1) begin : h sub w(.o(p)); end
endmodule
