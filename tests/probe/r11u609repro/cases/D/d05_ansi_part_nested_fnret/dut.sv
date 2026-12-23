module dut(input logic [7:0] d, output logic [2:0] o);
  function automatic logic [2:0] f(input logic [7:0] v);
    logic [2:0] e;
    begin
      e[1:0] = v[1:0];
      e[2] = v[2];
      f = e;
    end
  endfunction
  assign o = f(d);
endmodule
