interface ifc;
  task t(input integer a);
    $display("t %0d", a);
  endtask
endinterface

module m(ifc bus);
  initial bus.t(1);
endmodule

module top;
  ifc i();
  m mm(i);
endmodule
