interface ifc;
  task t(input integer a);
    $display("t %0d", a);
  endtask
endinterface

module sub;
  ifc i();
endmodule

module top;
  sub u();
  initial u.i.t(1);
endmodule
