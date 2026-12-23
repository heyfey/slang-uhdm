module sub(output logic [7:0] a, b, output logic [1:0] c, output logic [7:0] d, output logic signed [7:0] e, output logic [3:0] f);
//    assign a = 4'('x);
//    assign b = 4'('z);
//    assign c = 4'('x);
//    assign d = 4'('1);
//    assign e = 4'('x);
//    assign f = 4'('z);
endmodule
module top(output logic [7:0] a, b, output logic [1:0] c, output logic [7:0] d, output logic signed [7:0] e, output logic [3:0] f);
//    assign a = 4'('x);
//    assign b = 4'('z);
//    assign c = 4'('x);
//    assign d = 4'('1);
   assign e = 4'('x);
//    assign f = 4'('z);
   sub u();
endmodule
