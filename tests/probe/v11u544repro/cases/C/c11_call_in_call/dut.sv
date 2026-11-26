module dut (input logic [7:0] a, output logic [7:0] o);
  if (1) begin : g
    function automatic logic [7:0] f(logic [7:0] x);
      return x + 1;
    endfunction
    function automatic logic [7:0] h(logic [7:0] x);
      return x << 1;
    endfunction
    assign o = f(h(a));
  end
endmodule
