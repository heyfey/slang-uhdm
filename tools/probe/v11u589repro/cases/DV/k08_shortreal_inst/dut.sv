module m (output logic [1:0] a, shortreal b);
endmodule
module top; logic [1:0] a; shortreal b; m u (.a(a), .b(b)); endmodule
