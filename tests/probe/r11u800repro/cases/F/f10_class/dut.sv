package p;
  class c;
    int x;
    task run();
      fork : n
      join_any : n
      fork
      join_none
      x = 1;
    endtask
  endclass
endpackage
module top;
  p::c o;
  initial begin
    o = new();
    o.run();
  end
endmodule
