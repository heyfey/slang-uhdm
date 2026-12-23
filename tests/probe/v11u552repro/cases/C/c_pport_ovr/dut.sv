parameter int A = 5;
module ch #(parameter int M = A) (output logic o); assign o = 1'b0; endmodule
module top(output logic o, output logic o2); ch #(.M(9)) u(.o(o)); ch v(.o(o2)); endmodule
