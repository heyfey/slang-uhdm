module dut #(parameter bit P = 1'b1) (input logic [3:0] i, output logic [3:0] o);
  typedef struct packed {logic [3:0] x;} S;
  if (P) begin : g
    typedef struct packed {S [1:0] a;} T;
    T w;
    assign o = i;
  end
endmodule
