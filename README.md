# Log Loss Detector Forwarder for Splunk

**Download:** [log_loss_detector_forwarder_for_splunk-1.1.0.tgz](https://github.com/zmour/log_loss_detector_forwarder_for_splunk/releases/latest)

Companion package of **Log Loss Detector for Splunk**. Deploy it to Universal or Heavy Forwarders with your
Deployment Server (enable *Restart splunkd*). No configuration.

- Linux/Unix: `bin/canary.sh` (POSIX shell).
- Windows: `bin/canary.cmd` running `bin/canary.ps1`.

Each run emits 10 numbered events per minute with sourcetype `pipeline:canary` to the forwarder's default
index, through its normal outputs. Install **Log Loss Detector for Splunk** on your search head to see loss,
duplicates and latency per forwarder.

Support: Ali Zemour - ali.zemour@gmail.com

## License

Apache-2.0. Bundled libraries keep their own license.
