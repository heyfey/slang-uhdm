module dut #(parameter bit P = 1'b1) (input logic [3:0] i, output logic [3:0] o);
  if (P) begin : g
    typedef struct packed {logic [3:0] x;} S; typedef union packed {S [1:0] a; logic [7:0] b;} T;
    T w;
    assign o = i;
  end
endmodule
