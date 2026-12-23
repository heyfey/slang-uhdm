module dut (input logic [7:0] a, output logic [7:0] o);
  if (1) begin : g
    logic [7:0] r;
    function automatic void f(logic [7:0] x);
      $display("%d", x);
    endfunction
    always_comb begin
      f(a);
      o = a;
    end
  end
endmodule
