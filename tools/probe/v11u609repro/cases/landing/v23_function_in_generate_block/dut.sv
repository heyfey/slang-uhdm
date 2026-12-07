module dut (input logic [7:0] d, output logic [2:0] o [2]);
  for (genvar i = 0; i < 2; i++) begin : g
    function automatic logic [2:0] f(input logic [7:0] v);
      logic [2:0] e;
      logic [2:0] r;
      e = 3'b0;
      e[0] = v[i];
      r = e;
      if (e != 3'b0) r = 3'b1;
      return r;
    endfunction
    assign o[i] = f(d);
  end
endmodule
