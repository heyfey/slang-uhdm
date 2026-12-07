module dut(input logic [7:0] d, output logic [2:0] o);
  function automatic logic [2:0] f(input logic [7:0] v);
    logic [2:0] e;
    logic [2:0] r;
    r = 3'b0;
    begin
      e[0] = v[1];
      for (int i = 0; i < 1; i++) if (e != 3'b0) r = 3'b1;
    end
    return r;
  endfunction
  assign o = f(d);
endmodule
