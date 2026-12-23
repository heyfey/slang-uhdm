typedef logic [3:0] T;
module dut #(parameter bit P = 1'b1) (input logic [3:0] i, output logic [3:0] o);
  function automatic logic [3:0] f(input logic [3:0] x); return x; endfunction
  if (P) begin : g
    T w = f(i);
    assign o = i;
  end
endmodule
