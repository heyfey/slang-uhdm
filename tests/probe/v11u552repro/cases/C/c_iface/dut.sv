parameter int A = 5;
interface ii; localparam M = A; logic s; endinterface
module top(output logic o); ii i0(); assign o = i0.s; endmodule
