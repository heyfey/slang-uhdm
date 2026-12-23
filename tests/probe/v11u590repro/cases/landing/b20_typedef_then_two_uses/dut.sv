module dut #(parameter bit P = 1'b1) (input logic [3:0] i, output logic [3:0] o);
  if (P) begin : g
    typedef struct packed {logic [3:0] a;} T;
    T w;
    T v;
    assign o = i;
  end
endmodule
