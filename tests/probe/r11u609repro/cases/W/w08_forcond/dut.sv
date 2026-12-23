module dut(input logic [7:0] d, output logic [2:0] o);
  logic [2:0] q;
  task automatic g(input logic [2:0] a);
    q = a;
  endtask
  function automatic logic [2:0] h(input logic [2:0] a);
    return a;
  endfunction
  function automatic logic [2:0] f(input logic [7:0] v);
    logic [2:0] e;
    logic [2:0] r;
    r = 3'b0;
    begin
      e[0] = v[1];
      for (int i = 0; i < e; i++) r = r + 1;
    end
    return r;
  endfunction
  assign o = f(d);
endmodule
