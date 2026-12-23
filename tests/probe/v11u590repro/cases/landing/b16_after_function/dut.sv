typedef struct packed {logic [3:0] a;} T;
module dut #(parameter bit P = 1'b1) (input logic [3:0] i, output logic [3:0] o);
  if (P) begin : g
    function automatic logic [3:0] f(input logic [3:0] x);
      return x;
    endfunction
    T w;
    assign o = f(i);
  end
endmodule
