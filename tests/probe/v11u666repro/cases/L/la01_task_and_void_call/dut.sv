module top(input logic [3:0] a, output logic [3:0] o);
  task automatic t(input logic [3:0] v, output logic [3:0] w);
    w = v;
  endtask
  function automatic logic [3:0] f(input logic [3:0] v);
    return v;
  endfunction
  always_comb begin
    o = 4'd0;
    c1: t(a, o);
    c2: void'(f(a));
  end
endmodule
