module m;
  function automatic logic [7:0] f(input logic [7:0] a, b [3:0]);
    return a;
  endfunction
  task automatic t(input logic [7:0] a [1:0], b);
  endtask
endmodule
