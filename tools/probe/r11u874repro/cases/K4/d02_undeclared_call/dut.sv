// K4b (residue of ClassExtendParam): a parameterized class's task calls a task no file declares,
// with a method call argument (slang checks no body of a generic class nobody specializes)
package p;
  class comp;
    function string get_full_name();
    endfunction
  endclass
  class seq #(type BASE = comp) extends BASE;
    protected comp m_sequencer;
    virtual task body();
      report_warning(m_sequencer.get_full_name());
    endtask
  endclass
endpackage
