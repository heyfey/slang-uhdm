module dut(input logic [7:0] d, output logic [2:0] o);
  function automatic logic [2:0] f(input logic [7:0] v);
    logic [2:0] e;
    logic [2:0] r;
    begin
    e[1:0] = v[1:0];
    r = e;
    end
    return r;
  endfunction
  assign o = f(d);
endmodule
