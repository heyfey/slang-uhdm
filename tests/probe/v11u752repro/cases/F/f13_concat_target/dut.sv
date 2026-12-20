module sub(output logic [3:0] o, output logic [3:0] p); assign {o, p} = '0; endmodule
module top(output logic [3:0] o, output logic [3:0] p); if (0) begin : g sub u(.o(o), .p(p)); end endmodule
