module dut #(parameter int P = 2) (input logic [7:0] a, output logic [7:0] o);
  if (1) begin : g
    function automatic logic [7:0] f(logic [7:0] x, int y);
      return x + y;
    endfunction
    assign o = f(a[3:0] + 1, P * 2);
  end
endmodule
