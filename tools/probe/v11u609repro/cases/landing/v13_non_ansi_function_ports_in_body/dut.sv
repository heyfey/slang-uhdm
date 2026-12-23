module dut (input logic [7:0] d, output logic [2:0] o);
  function logic [2:0] f;
    input logic [7:0] v;
    logic [2:0] e;
    begin
      e = 3'b0;
      e[0] = v[1];
      f = e;
    end
  endfunction
  assign o = f(d);
endmodule
