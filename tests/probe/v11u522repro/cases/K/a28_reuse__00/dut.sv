module sub #(parameter int unsigned K = 5) (output logic [15:0] o, output logic [7:0] p, output logic [31:0] q);
   assign o = K;
//    assign p = K;
//    assign q = K;
endmodule
module top(output logic [15:0] o, output logic [7:0] p, output logic [31:0] q);
   localparam logic [1:0][15:0] T = '{16'hABCD, 16'h1234};
   localparam logic [7:0] N = 8'h5a;
   sub #(.K(T[1])) u1(o, p, q);
   sub #(.K(N)) u2();
   sub #(.K(4'b1010)) u3();
endmodule
