class C;
  task t(input signed b);
  endtask
endclass
module dut;
  initial begin
    C c = new;
    c.t(1'b1);
  end
endmodule
