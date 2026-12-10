module sub #(parameter bit P = 1'b1) (input logic [3:0] i, output logic [3:0] o);
  if (P) begin : g
    typedef struct packed {logic [3:0] x;} S; typedef struct packed {S [1:0] a;} T;
    T w;
    assign o = i;
  end
endmodule
module dut(input logic [3:0] i, output logic [3:0] o, output logic [3:0] p);
  sub u1(.i(i), .o(o));
  sub u2(.i(i), .o(p));
endmodule
