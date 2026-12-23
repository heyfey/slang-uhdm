class R;
  extern static task t(int a);
endclass
task R::t(int a);
endtask
module top;
  initial begin
    R::t(1);
  end
endmodule
