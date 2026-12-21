package p;
  function chandle open_it(string name);
    return c_open(name, 1'b0, 3);
  endfunction
  function int size_of(chandle h);
    return c_size(h) + 1;
  endfunction
  function int early(chandle h);
    return c_size(h);
  endfunction
  import "DPI-C" function chandle c_open(string name, bit ro, int mode);
  import "DPI-C" function int c_size(chandle h);
  function int late(chandle h);
    return c_size(h);
  endfunction
endpackage
module top;
  chandle h;
  int n;
  initial begin
    h = p::open_it("a");
    n = p::size_of(h) + p::early(h) + p::late(h);
  end
endmodule
