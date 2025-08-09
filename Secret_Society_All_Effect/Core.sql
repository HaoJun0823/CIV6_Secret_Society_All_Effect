-- Core
-- Author: HaoJun0823
-- DateCreated: 7/5/2021 6:09:44 PM
--------------------------------------------------------------
--DATA FILE:\Sid Meier's Civilization VI\DLC\Ethiopia\Data\Ethiopia_SecretSocieties_MODE.xml

CREATE TABLE "SSAE_GovernorPromotionModifiers" (
		"GovernorPromotionType" TEXT NOT NULL,
		"ModifierId" TEXT NOT NULL);

CREATE TABLE "SSAE_FAKE_GovernorPromotionModifiers" (
		"GovernorPromotionType" TEXT NOT NULL,
		"ModifierId" TEXT NOT NULL);

--BUILD FAKE DATA

INSERT INTO SSAE_FAKE_GovernorPromotionModifiers (GovernorPromotionType,ModifierId) select * from GovernorPromotionModifiers 
where GovernorPromotionType in 
(select GovernorPromotion from GovernorPromotionSets where GovernorType = 'GOVERNOR_VOIDSINGERS');

INSERT INTO SSAE_FAKE_GovernorPromotionModifiers (GovernorPromotionType,ModifierId) select * from GovernorPromotionModifiers 
where GovernorPromotionType in 
(select GovernorPromotion from GovernorPromotionSets where GovernorType = 'GOVERNOR_HERMETIC_ORDER');

INSERT INTO SSAE_FAKE_GovernorPromotionModifiers (GovernorPromotionType,ModifierId) select * from GovernorPromotionModifiers 
where GovernorPromotionType in 
(select GovernorPromotion from GovernorPromotionSets where GovernorType = 'GOVERNOR_SANGUINE_PACT');

INSERT INTO SSAE_FAKE_GovernorPromotionModifiers (GovernorPromotionType,ModifierId) select * from GovernorPromotionModifiers 
where GovernorPromotionType in 
(select GovernorPromotion from GovernorPromotionSets where GovernorType = 'GOVERNOR_OWLS_OF_MINERVA');

--GOVERNOR_OWLS_OF_MINERVA

INSERT INTO SSAE_GovernorPromotionModifiers (GovernorPromotionType,ModifierId) select * from SSAE_FAKE_GovernorPromotionModifiers 
where GovernorPromotionType in 
(select GovernorPromotion from GovernorPromotionSets where GovernorType = 'GOVERNOR_VOIDSINGERS');

INSERT INTO SSAE_GovernorPromotionModifiers (GovernorPromotionType,ModifierId) select * from SSAE_FAKE_GovernorPromotionModifiers 
where GovernorPromotionType in 
(select GovernorPromotion from GovernorPromotionSets where GovernorType = 'GOVERNOR_HERMETIC_ORDER');

INSERT INTO SSAE_GovernorPromotionModifiers (GovernorPromotionType,ModifierId) select * from SSAE_FAKE_GovernorPromotionModifiers 
where GovernorPromotionType in 
(select GovernorPromotion from GovernorPromotionSets where GovernorType = 'GOVERNOR_SANGUINE_PACT');

UPDATE SSAE_GovernorPromotionModifiers set GovernorPromotionType = 'GOVERNOR_PROMOTION_OWLS_OF_MINERVA_1' WHERE GovernorPromotionType LIKE '%_1';
UPDATE SSAE_GovernorPromotionModifiers set GovernorPromotionType = 'GOVERNOR_PROMOTION_OWLS_OF_MINERVA_2' WHERE GovernorPromotionType LIKE '%_2';
UPDATE SSAE_GovernorPromotionModifiers set GovernorPromotionType = 'GOVERNOR_PROMOTION_OWLS_OF_MINERVA_3' WHERE GovernorPromotionType LIKE '%_3';
UPDATE SSAE_GovernorPromotionModifiers set GovernorPromotionType = 'GOVERNOR_PROMOTION_OWLS_OF_MINERVA_4' WHERE GovernorPromotionType LIKE '%_4';

INSERT INTO GovernorPromotionModifiers (GovernorPromotionType,ModifierId) select * from SSAE_GovernorPromotionModifiers;
Delete FROM SSAE_GovernorPromotionModifiers;

--GOVERNOR_VOIDSINGERS

INSERT INTO SSAE_GovernorPromotionModifiers (GovernorPromotionType,ModifierId) select * from SSAE_FAKE_GovernorPromotionModifiers 
where GovernorPromotionType in 
(select GovernorPromotion from GovernorPromotionSets where GovernorType = 'GOVERNOR_OWLS_OF_MINERVA');

INSERT INTO SSAE_GovernorPromotionModifiers (GovernorPromotionType,ModifierId) select * from SSAE_FAKE_GovernorPromotionModifiers 
where GovernorPromotionType in 
(select GovernorPromotion from GovernorPromotionSets where GovernorType = 'GOVERNOR_HERMETIC_ORDER');

INSERT INTO SSAE_GovernorPromotionModifiers (GovernorPromotionType,ModifierId) select * from SSAE_FAKE_GovernorPromotionModifiers 
where GovernorPromotionType in 
(select GovernorPromotion from GovernorPromotionSets where GovernorType = 'GOVERNOR_SANGUINE_PACT');

UPDATE SSAE_GovernorPromotionModifiers set GovernorPromotionType = 'GOVERNOR_PROMOTION_VOIDSINGERS_1' WHERE GovernorPromotionType LIKE '%_1';
UPDATE SSAE_GovernorPromotionModifiers set GovernorPromotionType = 'GOVERNOR_PROMOTION_VOIDSINGERS_2' WHERE GovernorPromotionType LIKE '%_2';
UPDATE SSAE_GovernorPromotionModifiers set GovernorPromotionType = 'GOVERNOR_PROMOTION_VOIDSINGERS_3' WHERE GovernorPromotionType LIKE '%_3';
UPDATE SSAE_GovernorPromotionModifiers set GovernorPromotionType = 'GOVERNOR_PROMOTION_VOIDSINGERS_4' WHERE GovernorPromotionType LIKE '%_4';

INSERT INTO GovernorPromotionModifiers (GovernorPromotionType,ModifierId) select * from SSAE_GovernorPromotionModifiers;
Delete FROM SSAE_GovernorPromotionModifiers;

--GOVERNOR_HERMETIC_ORDER

INSERT INTO SSAE_GovernorPromotionModifiers (GovernorPromotionType,ModifierId) select * from SSAE_FAKE_GovernorPromotionModifiers 
where GovernorPromotionType in 
(select GovernorPromotion from GovernorPromotionSets where GovernorType = 'GOVERNOR_OWLS_OF_MINERVA');

INSERT INTO SSAE_GovernorPromotionModifiers (GovernorPromotionType,ModifierId) select * from SSAE_FAKE_GovernorPromotionModifiers 
where GovernorPromotionType in 
(select GovernorPromotion from GovernorPromotionSets where GovernorType = 'GOVERNOR_VOIDSINGERS');

INSERT INTO SSAE_GovernorPromotionModifiers (GovernorPromotionType,ModifierId) select * from SSAE_FAKE_GovernorPromotionModifiers 
where GovernorPromotionType in 
(select GovernorPromotion from GovernorPromotionSets where GovernorType = 'GOVERNOR_SANGUINE_PACT');

UPDATE SSAE_GovernorPromotionModifiers set GovernorPromotionType = 'GOVERNOR_PROMOTION_HERMETIC_ORDER_1' WHERE GovernorPromotionType LIKE '%_1';
UPDATE SSAE_GovernorPromotionModifiers set GovernorPromotionType = 'GOVERNOR_PROMOTION_HERMETIC_ORDER_2' WHERE GovernorPromotionType LIKE '%_2';
UPDATE SSAE_GovernorPromotionModifiers set GovernorPromotionType = 'GOVERNOR_PROMOTION_HERMETIC_ORDER_3' WHERE GovernorPromotionType LIKE '%_3';
UPDATE SSAE_GovernorPromotionModifiers set GovernorPromotionType = 'GOVERNOR_PROMOTION_HERMETIC_ORDER_4' WHERE GovernorPromotionType LIKE '%_4';

INSERT INTO GovernorPromotionModifiers (GovernorPromotionType,ModifierId) select * from SSAE_GovernorPromotionModifiers;
Delete FROM SSAE_GovernorPromotionModifiers;

--GOVERNOR_SANGUINE_PACT

INSERT INTO SSAE_GovernorPromotionModifiers (GovernorPromotionType,ModifierId) select * from SSAE_FAKE_GovernorPromotionModifiers 
where GovernorPromotionType in 
(select GovernorPromotion from GovernorPromotionSets where GovernorType = 'GOVERNOR_OWLS_OF_MINERVA');

INSERT INTO SSAE_GovernorPromotionModifiers (GovernorPromotionType,ModifierId) select * from SSAE_FAKE_GovernorPromotionModifiers 
where GovernorPromotionType in 
(select GovernorPromotion from GovernorPromotionSets where GovernorType = 'GOVERNOR_VOIDSINGERS');

INSERT INTO SSAE_GovernorPromotionModifiers (GovernorPromotionType,ModifierId) select * from SSAE_FAKE_GovernorPromotionModifiers 
where GovernorPromotionType in 
(select GovernorPromotion from GovernorPromotionSets where GovernorType = 'GOVERNOR_HERMETIC_ORDER');

UPDATE SSAE_GovernorPromotionModifiers set GovernorPromotionType = 'GOVERNOR_PROMOTION_SANGUINE_PACT_1' WHERE GovernorPromotionType LIKE '%_1';
UPDATE SSAE_GovernorPromotionModifiers set GovernorPromotionType = 'GOVERNOR_PROMOTION_SANGUINE_PACT_2' WHERE GovernorPromotionType LIKE '%_2';
UPDATE SSAE_GovernorPromotionModifiers set GovernorPromotionType = 'GOVERNOR_PROMOTION_SANGUINE_PACT_3' WHERE GovernorPromotionType LIKE '%_3';
UPDATE SSAE_GovernorPromotionModifiers set GovernorPromotionType = 'GOVERNOR_PROMOTION_SANGUINE_PACT_4' WHERE GovernorPromotionType LIKE '%_4';

INSERT INTO GovernorPromotionModifiers (GovernorPromotionType,ModifierId) select * from SSAE_GovernorPromotionModifiers;
Delete FROM SSAE_GovernorPromotionModifiers;

--DONE
Delete FROM SSAE_FAKE_GovernorPromotionModifiers;

DROP TABLE SSAE_GovernorPromotionModifiers;
DROP TABLE SSAE_FAKE_GovernorPromotionModifiers;