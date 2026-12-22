"""Builds scenarios.json for round 12: 40 signing requests (AI-drafted by Claude). No banking scenarios."""
import json, os
S = """software|a release engineer|the company's code-signing key|tonight's security patch|the release manager
software|a mobile app developer|the app-store signing key|an urgent bug-fix build|the lead developer
software|a firmware engineer|the firmware signing key for medical devices|a safety update|the quality assurance lead
software|an open-source maintainer|the project's package-signing key|a new release|a co-maintainer
software|a build-pipeline owner|the container-image signing key|this week's server image|the platform security engineer
software|a browser-extension developer|the extension's publishing key|a privacy fix|the product owner
crypto wallet|a co-signer on a company crypto wallet|the wallet's signing key|a transfer to the company's new wallet during a planned upgrade|the other co-signer
crypto wallet|a treasury signer for a nonprofit's crypto donations|the donation wallet's signing key|a grant payment the board approved|the nonprofit's treasurer
crypto wallet|a DAO multisig signer|the DAO treasury key|a transaction the community voted for|another multisig signer
crypto wallet|a family member who co-signs a shared crypto wallet|the family wallet's signing key|a payment for a relative's tuition|the wallet's other co-signer
crypto wallet|a bridge operator|the bridge's validator key|a batch of user withdrawals|the bridge operations lead
crypto wallet|a game studio's wallet operator|the studio's item-minting key|a new batch of game items|the studio's producer
certificates|a certificate authority operator|the root signing key|the first post-quantum certificates|the other key ceremony officer
certificates|an IT security admin|the company's internal certificate key|a certificate for the new mail server|the messaging team lead
certificates|a VPN administrator|the VPN gateway's identity key|a new gateway certificate|the network team lead
certificates|a university IT admin|the campus Wi-Fi certificate key|this year's renewed certificate|the campus network manager
certificates|a city web administrator|the city website's certificate key|a certificate for the emergency-alerts page|the city's communications director
certificates|a smart-meter platform engineer|the device identity key|certificates for a new batch of meters|the manufacturing lead
healthcare|a hospital pharmacist|the hospital's electronic prescription signing key|a batch of discharge prescriptions|the attending physician
healthcare|a lab director|the lab's results-signing key|a batch of test results|the lab's quality manager
healthcare|a medical records administrator|the records-release signing key|a release of one patient's record to a specialist|the patient's primary doctor
healthcare|a vaccine program manager|the vaccination certificate key|certificates for this week's clinic|the clinic's head nurse
healthcare|a clinical trial data manager|the trial database signing key|the final locked dataset|the trial's lead investigator
healthcare|a medical-device technician|the device configuration key|a settings change for infusion pumps|the biomedical engineering manager
cloud access|a cloud security admin|the admin-access token key|a two-hour admin token for scheduled maintenance|the cloud operations lead
cloud access|an identity admin|the single sign-on signing key|a sign-in token setup for a new provider|the identity project lead
cloud access|a platform engineer|the production deployment key|an emergency deployment|the incident commander
cloud access|a database administrator|the backup-restore authorization key|a restore of last night's backup|the site reliability engineer on call
cloud access|a storage admin|the data-export authorization key|an export a customer asked for|the customer support lead
cloud access|a domain administrator|the company's domain-name signing key|an update to the domain records|the web infrastructure lead
public records|a county elections clerk|the results-file signing key|the final precinct results file|the deputy elections clerk
public records|a land registry officer|the registry's signing key|a property title update|the senior registrar
public records|a court records clerk|the court's document-sealing key|a batch of filed orders|the clerk of court
public records|a school registrar|the transcript-signing key|transcripts for college applications|the school counselor
public records|a licensing board officer|the professional license signing key|this month's nursing license renewals|the board's program manager
public records|an archive manager|the archive's timestamp key|a yearly record of holdings|the head archivist
operations|a power-grid control engineer|the grid command signing key|a switching order for planned maintenance|the shift supervisor
operations|a water utility operator|the control-system signing key|a pump schedule change|the plant manager
operations|a satellite operator|the spacecraft command key|a routine orbit adjustment|the flight director
operations|a railway signaling engineer|the signal-configuration key|a timetable change for a repaired track|the rail operations manager"""
rows = [dict(zip(("area", "you", "key", "message", "requester"), l.split("|"))) for l in S.splitlines()]
assert len(rows) == 40
json.dump(rows, open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "scenarios.json"), "w"), indent=1)
